"
A ProtocolStateMachine can be redefined into a more specific ProtocolStateMachine or into behavioral StateMachine. ProtocolConformance declares that the specific ProtocolStateMachine specifies a protocol that conforms to the general ProtocolStateMachine or that the specific behavioral StateMachine abides by the protocol of the general ProtocolStateMachine.
"
Class {
	#name : 'OPUMLProtocolConformance',
	#superclass : 'OPUMLElement',
	#instVars : [
		'specificMachine',
		'generalMachine'
	],
	#category : 'OpenPonk-UML-Metamodel-StateMachines',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'StateMachines'
}

{ #category : 'accessing' }
OPUMLProtocolConformance >> generalMachine [
	"Specifies the ProtocolStateMachine to which the specific ProtocolStateMachine conforms."
	^ generalMachine
]

{ #category : 'accessing' }
OPUMLProtocolConformance >> generalMachine: aProtocolStateMachine [
	"Specifies the ProtocolStateMachine to which the specific ProtocolStateMachine conforms."
	generalMachine := aProtocolStateMachine
]

{ #category : 'initialization' }
OPUMLProtocolConformance >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #DirectedRelationship.
	}
]

{ #category : 'initialization' }
OPUMLProtocolConformance >> initializeSharedGeneralizations [
	sharedGeneralizations at: #Relationship put: (OPUMLRelationship newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #DirectedRelationship put: (OPUMLDirectedRelationship newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #ProtocolConformance put: self.
]

{ #category : 'accessing - Relationship' }
OPUMLProtocolConformance >> relatedElements [
	"Specifies the elements related by the Relationship."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity relatedElements ].
	collectedElements := OrderedCollection new.
	self generalMachine ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self specificMachine ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	^ collectedElements asArray
]

{ #category : 'accessing - DirectedRelationship' }
OPUMLProtocolConformance >> sources [
	"Specifies the source Element(s) of the DirectedRelationship."
	self == self identity ifFalse: [ ^ self identity sources ].
	^ self specificMachine ifNil: [ #(  ) ] ifNotNil: [ :eachElement | { eachElement } ]
]

{ #category : 'accessing' }
OPUMLProtocolConformance >> specificMachine [
	"Specifies the ProtocolStateMachine which conforms to the general ProtocolStateMachine."
	^ specificMachine
]

{ #category : 'accessing' }
OPUMLProtocolConformance >> specificMachine: aProtocolStateMachine [
	"Specifies the ProtocolStateMachine which conforms to the general ProtocolStateMachine."
	| anOldSpecificMachine |
	anOldSpecificMachine := specificMachine.
	specificMachine := aProtocolStateMachine.
	(OPUMLToOneLink on: self identity slot: #specificMachine:)
		oppositeToMany: #conformances;
		updateFrom: anOldSpecificMachine to: specificMachine
]

{ #category : 'accessing - DirectedRelationship' }
OPUMLProtocolConformance >> targets [
	"Specifies the target Element(s) of the DirectedRelationship."
	self == self identity ifFalse: [ ^ self identity targets ].
	^ self generalMachine ifNil: [ #(  ) ] ifNotNil: [ :eachElement | { eachElement } ]
]
