"
A ConnectionPointReference represents a usage (as part of a submachine State) of an entry/exit point Pseudostate defined in the StateMachine referenced by the submachine State.
"
Class {
	#name : 'OPUMLConnectionPointReference',
	#superclass : 'OPUMLElement',
	#instVars : [
		'exits',
		'state',
		'entries'
	],
	#category : 'OpenPonk-UML-Metamodel-StateMachines',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'StateMachines'
}

{ #category : 'private - Vertex' }
OPUMLConnectionPointReference >> basicIncomings [
	^ (sharedGeneralizations at: #Vertex) basicIncomings
]

{ #category : 'private - Vertex' }
OPUMLConnectionPointReference >> basicOutgoings [
	^ (sharedGeneralizations at: #Vertex) basicOutgoings
]

{ #category : 'accessing - NamedElement' }
OPUMLConnectionPointReference >> clientDependencies [
	^ (sharedGeneralizations at: #NamedElement) clientDependencies
]

{ #category : 'accessing - NamedElement' }
OPUMLConnectionPointReference >> clientDependencies: aDependency [
	(sharedGeneralizations at: #NamedElement) clientDependencies: aDependency
]

{ #category : 'accessing - Vertex' }
OPUMLConnectionPointReference >> container [
	^ (sharedGeneralizations at: #Vertex) container
]

{ #category : 'accessing - Vertex' }
OPUMLConnectionPointReference >> container: aRegion [
	(sharedGeneralizations at: #Vertex) container: aRegion
]

{ #category : 'accessing' }
OPUMLConnectionPointReference >> entries [
	"The entryPoint Pseudostates corresponding to this connection point."
	^ entries ifNil: [ entries := OrderedCollection new ]
]

{ #category : 'accessing' }
OPUMLConnectionPointReference >> entries: aPseudostate [
	"The entryPoint Pseudostates corresponding to this connection point."
	entries := aPseudostate
]

{ #category : 'accessing' }
OPUMLConnectionPointReference >> exits [
	"The exitPoints kind Pseudostates corresponding to this connection point."
	^ exits ifNil: [ exits := OrderedCollection new ]
]

{ #category : 'accessing' }
OPUMLConnectionPointReference >> exits: aPseudostate [
	"The exitPoints kind Pseudostates corresponding to this connection point."
	exits := aPseudostate
]

{ #category : 'accessing - Vertex' }
OPUMLConnectionPointReference >> incomings [
	^ (sharedGeneralizations at: #Vertex) incomings
]

{ #category : 'initialization' }
OPUMLConnectionPointReference >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #Vertex.
	}
]

{ #category : 'initialization' }
OPUMLConnectionPointReference >> initializeSharedGeneralizations [
	sharedGeneralizations at: #NamedElement put: (OPUMLNamedElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Vertex put: (OPUMLVertex newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #ConnectionPointReference put: self.
]

{ #category : 'accessing - NamedElement' }
OPUMLConnectionPointReference >> name [
	^ (sharedGeneralizations at: #NamedElement) name
]

{ #category : 'accessing - NamedElement' }
OPUMLConnectionPointReference >> name: aString [
	(sharedGeneralizations at: #NamedElement) name: aString
]

{ #category : 'accessing - NamedElement' }
OPUMLConnectionPointReference >> nameExpression [
	^ (sharedGeneralizations at: #NamedElement) nameExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLConnectionPointReference >> nameExpression: aStringExpression [
	(sharedGeneralizations at: #NamedElement) nameExpression: aStringExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLConnectionPointReference >> namespace [
	^ (sharedGeneralizations at: #NamedElement) namespace
]

{ #category : 'accessing - Vertex' }
OPUMLConnectionPointReference >> outgoings [
	^ (sharedGeneralizations at: #Vertex) outgoings
]

{ #category : 'accessing' }
OPUMLConnectionPointReference >> ownedElements [
	"The Elements owned by this Element."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedElements ].
	collectedElements := OrderedCollection new.
	self nameExpression ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self ownedComments do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - NamedElement' }
OPUMLConnectionPointReference >> qualifiedName [
	^ (sharedGeneralizations at: #NamedElement) qualifiedName
]

{ #category : 'accessing' }
OPUMLConnectionPointReference >> state [
	"The State in which the ConnectionPointReference is defined."
	^ state
]

{ #category : 'accessing' }
OPUMLConnectionPointReference >> state: aState [
	"The State in which the ConnectionPointReference is defined."
	| anOldState |
	anOldState := state.
	state := aState.
	(OPUMLToOneLink on: self identity slot: #state:)
		oppositeToMany: #connections;
		updateFrom: anOldState to: state
]

{ #category : 'accessing - NamedElement' }
OPUMLConnectionPointReference >> visibility [
	^ (sharedGeneralizations at: #NamedElement) visibility
]

{ #category : 'accessing - NamedElement' }
OPUMLConnectionPointReference >> visibility: aVisibilityKind [
	(sharedGeneralizations at: #NamedElement) visibility: aVisibilityKind
]
