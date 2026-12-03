"
A DirectedRelationship represents a relationship between a collection of source model Elements and a collection of target model Elements.
"
Class {
	#name : 'OPUMLDirectedRelationship',
	#superclass : 'OPUMLElement',
	#category : 'OpenPonk-UML-Metamodel-CommonStructure',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'CommonStructure'
}

{ #category : 'initialization' }
OPUMLDirectedRelationship >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #Relationship.
	}
]

{ #category : 'initialization' }
OPUMLDirectedRelationship >> initializeSharedGeneralizations [
	sharedGeneralizations at: #Relationship put: (OPUMLRelationship newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #DirectedRelationship put: self.
]

{ #category : 'accessing - Relationship' }
OPUMLDirectedRelationship >> relatedElements [
	"Specifies the elements related by the Relationship."
	self == self identity ifFalse: [ ^ self identity relatedElements ].
	^ #(  )
]

{ #category : 'accessing' }
OPUMLDirectedRelationship >> sources [
	"Specifies the source Element(s) of the DirectedRelationship."
	self == self identity ifFalse: [ ^ self identity sources ].
	^ #(  )
]

{ #category : 'accessing' }
OPUMLDirectedRelationship >> targets [
	"Specifies the target Element(s) of the DirectedRelationship."
	self == self identity ifFalse: [ ^ self identity targets ].
	^ #(  )
]
