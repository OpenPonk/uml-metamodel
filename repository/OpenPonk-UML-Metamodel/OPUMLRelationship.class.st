"
Relationship is an abstract concept that specifies some kind of relationship between Elements.
"
Class {
	#name : 'OPUMLRelationship',
	#superclass : 'OPUMLElement',
	#category : 'OpenPonk-UML-Metamodel-CommonStructure',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'CommonStructure'
}

{ #category : 'initialization' }
OPUMLRelationship >> initializeDirectGeneralizations [
	directGeneralizations := {
	}
]

{ #category : 'initialization' }
OPUMLRelationship >> initializeSharedGeneralizations [
	sharedGeneralizations at: #Relationship put: self.
]

{ #category : 'accessing' }
OPUMLRelationship >> relatedElements [
	"Specifies the elements related by the Relationship."
	self == self identity ifFalse: [ ^ self identity relatedElements ].
	^ #(  )
]
